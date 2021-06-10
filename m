From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Refactor alsa-project programs
Date: Thu, 10 Jun 2021 08:38:11 +0000
Message-ID: <126440.c858430481@nixpkgs.nixlore.dev>
In-Reply-To: <126440@nixpkgs.nixlore.dev>
References: <126440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126440#issuecomment-858430481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot references in `nixos/**`; apparently they caused evaluation issues: 2ee7814 (unfortunately not discovered by CI)
