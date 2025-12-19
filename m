From: "yjymosheng" <yjymosheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: prune and improve examples
Date: Fri, 19 Dec 2025 17:35:00 +0000
Message-ID: <139895.c3675942286@nixpkgs.nixlore.dev>
In-Reply-To: <139895@nixpkgs.nixlore.dev>
References: <139895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139895#issuecomment-3675942286
X-GitHub-Login: yjymosheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi [@roberth](https://github.com/roberth) , thanks for the detailed explanation!您好，感谢您的详细解释！
>
> > Perhaps the functions could be harmonized, so that both support copyToRoot and a new symlinkToRoot based on symlinkJoin.或许可以协调这些功能，使它们都支持 copyToRoot 和基于 symlinkJoin 的新 symlinkToRoot。
>
> For a short-term improvement, I’m planning to update the examples to use buildEnv / copyToRoot instead of direct contents.为了短期内改进，我计划更新示例，使用 buildEnv / copyToRoot 而不是直接使用内容。
>
> Would such a change be acceptable for merging, or do you recommend waiting for the interface harmonization you mentioned?这样的改动是否可以接受并入？还是建议等待您提到的接口协调完成后再进行？

Oh, sorry . I realized that in the current examples buildImage no longer uses contents.
Sorry, I didn’t notice this before.

Is there anything I can do right now? I'm looking for a suitable entry point to learn about NIX.
