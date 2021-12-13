From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.6.0 -> 0.6.1
Date: Mon, 13 Dec 2021 09:29:00 +0000
Message-ID: <150514.c992270613@nixpkgs.nixlore.dev>
In-Reply-To: <150514@nixpkgs.nixlore.dev>
References: <150514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150514#issuecomment-992270613
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks good to me in itself. That's more a miss on my part, but let's get bpftrace/bcc tested on libbpf updates too: could you please add
> 
> ```
>   passthru.tests = {
>     bpf = nixosTests.bpf;
>   };
> ```
> 
> as well?

Yes sure, added the passthru.
