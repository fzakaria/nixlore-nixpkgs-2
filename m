From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: add installCheckPhase to test binary successfully runs after build
Date: Wed, 11 May 2022 02:52:15 +0000
Message-ID: <172428.c1123123109@nixpkgs.nixlore.dev>
In-Reply-To: <172428@nixpkgs.nixlore.dev>
References: <172428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172428#issuecomment-1123123109
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak its failing using passthrough because read only homedir. Im unfamiliar with the newer way of doing the check, does it have any hooks for being able to export HOME env var with mktemp -d? I couldn't find anything in docs.
