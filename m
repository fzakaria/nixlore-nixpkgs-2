From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aften: apple silicon support
Date: Tue, 27 Jul 2021 11:17:15 +0000
Message-ID: <131666.c887427206@nixpkgs.nixlore.dev>
In-Reply-To: <131666@nixpkgs.nixlore.dev>
References: <131666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131666#issuecomment-887427206
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the "Basic evaluations checks" are failing. I've isolated it to the line adding `platforms = [ "aarch64-darwin" ]`. 🤔
