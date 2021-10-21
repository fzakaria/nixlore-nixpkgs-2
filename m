From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cointop: 1.6.8 -> 1.6.9
Date: Thu, 21 Oct 2021 18:16:45 +0000
Message-ID: <142390.c948883768@nixpkgs.nixlore.dev>
In-Reply-To: <142390@nixpkgs.nixlore.dev>
References: <142390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142390#issuecomment-948883768
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cointop 1.6.9 uses `time.UnixMilli` which iirc was introduced in go 1.17, and both `buildGoModule` and `buildGoPackage` defaults to 1.16 right now
