From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: 8.7.0
Date: Thu, 09 Feb 2023 20:56:16 +0000
Message-ID: <215226.c1424828510@nixpkgs.nixlore.dev>
In-Reply-To: <215226@nixpkgs.nixlore.dev>
References: <215226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215226#issuecomment-1424828510
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> damn is there any way we can upgrade/patch onnxruntime around that?

I haven't tried. But it's what they use in the trunk

> I would think just having them available would be helpful

I think so too, especially that vendoring new releases out of nixpkgs tree is kind of cumbersome atm.

>  is there any harm in providing multiple releases

Only that it's extra attributes that can break and thus require keeping an eye on
