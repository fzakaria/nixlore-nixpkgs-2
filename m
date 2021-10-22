From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aarch64 AMIs
Date: Fri, 22 Oct 2021 12:16:08 +0000
Message-ID: <140992.c949576126@nixpkgs.nixlore.dev>
In-Reply-To: <140992@nixpkgs.nixlore.dev>
References: <140992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140992#issuecomment-949576126
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AmineChikhaoui could you take care of updating the upload script to support this? See https://github.com/NixOS/release-wiki/blob/f3d480dc73674a6198ea4f51db3234e1a5adcbc5/src/Release-Process-Walkthrough.md#after-release

@roberth I think it might not need a change yet, there is a bit of manual step when adding the ids to this file. The create-amis.sh just returns a JSON that is slightly different of the created amis iirc.
