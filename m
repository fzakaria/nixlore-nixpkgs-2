From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 16:17:32 +0000
Message-ID: <158486.c1104127356@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1104127356
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Thank you very much for reviewing & testing!

> And if I `s/no/yes/`, I get:
> 
> ```
> FATAL:   nvidia-container-cli not allowed in setuid mode
> ```

This is either a by-design restriction posted by the upstream or caused by the NixOS module bug you found in previous review. The latter is now fixed.

How about testing with plain-built singularity package? (without using the executable from the NixOS module)
