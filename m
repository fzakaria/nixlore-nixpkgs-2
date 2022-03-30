From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Wed, 30 Mar 2022 06:48:21 +0000
Message-ID: <157061.c1082692089@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1082692089
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I did verify that. My AMD Radeon RX 6800 supports VP9 acceleration if
I'm reading the vainfo output correctly.

On Wed, Mar 30, 2022, 8:28 AM Atemu ***@***.***> wrote:

> @justinkb <https://github.com/justinkb> make sure you're decoding a video
> that your GPU is able to accelerate. Many GPUs (especially older ones)
> don't have VP9 decoder hardware which you need for i.e. YouTube or Netflix.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1082675640>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABVHKCBSQHP64V2ER4Q5J3VCPYBXANCNFSM5M7EKXIA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
