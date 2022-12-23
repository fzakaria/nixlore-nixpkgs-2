From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Fri, 23 Dec 2022 23:29:51 +0000
Message-ID: <207109.c1364407353@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1364407353
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't gotten tensorflow working yet, but you should be able to use pytorch now when the next staging-next and #206995 is merged.
If you wanna test now, see: https://github.com/Madouura/nixpkgs/commit/df71e711026a37178f9a258f236db0e1a66e2f0b
You may need to add ``roctracer`` and ``rccl`` to ``LD_LIBRARY_PATH``.
