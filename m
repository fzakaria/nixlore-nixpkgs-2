From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20200225.2 -> 20200923.3
Date: Thu, 21 Jan 2021 13:56:41 +0000
Message-ID: <110323.c764659481@nixpkgs.nixlore.dev>
In-Reply-To: <110323@nixpkgs.nixlore.dev>
References: <110323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110323#issuecomment-764659481
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same story as #100827 and #107846, this will break lots of packages. abseil-cpp is designed to be vendored, not shared. We’re probably going to need to provide multiple versions.
