From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport action: run only when the label starts with 'backport'
Date: Mon, 14 Jun 2021 12:51:25 +0000
Message-ID: <126825.c860658757@nixpkgs.nixlore.dev>
In-Reply-To: <126825@nixpkgs.nixlore.dev>
References: <126825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126825#issuecomment-860658757
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [zeebe docs suggest](https://github.com/zeebe-io/backport-action) that the label selector should be done differently.
> 
> ```
>           ​#​ Optional​
>           ​#​ Regex pattern to match github labels​
>           ​#​ Must contain a capture group for target branchname​
>           ​#​ label_pattern: ^backport
> ```

That's orthogonal, it allows us to define what label is interpreted as valid backport label. The linked issue will still reproduce.
