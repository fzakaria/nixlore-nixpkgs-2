From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orc: disable failing test suite on armv7l
Date: Sun, 29 Aug 2021 07:37:18 +0000
Message-ID: <136081.c907745491@nixpkgs.nixlore.dev>
In-Reply-To: <136081@nixpkgs.nixlore.dev>
References: <136081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136081#issuecomment-907745491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case this is urgent, you could avoid the rebuilds by `postPatch = if condition then "patch" else null;`.  Then it would be good for master; otherwise I'd go for `staging-next` branch at this moment (one iteration faster than `staging`).
