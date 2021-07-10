From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 10 Jul 2021 15:35:04 +0000
Message-ID: <119110.c877656790@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-877656790
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin https://github.com/NixOS/nixpkgs/commit/fe2503d9d5cd9ad87e77916b3fc779bffb3f10cb *should* work. The main difference is setting the HOME to the state directory (EDIT: any directory seems to work, it just needs to be writable as it writes some debug logs there, so maybe we should choose another directory). Maybe we could also set the home directory of the peertube user and add the env variables in their env so we don't need the peertube-env script at all.
