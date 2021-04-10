From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: provide a better error message when "imports" contains a list
Date: Sat, 10 Apr 2021 21:31:24 +0000
Message-ID: <114955.c817204850@nixpkgs.nixlore.dev>
In-Reply-To: <114955@nixpkgs.nixlore.dev>
References: <114955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114955#issuecomment-817204850
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nbp
> Thanks!
> This would be even better if the error message were to suggest how to fix the error.

This is what I've come up with

![image](https://user-images.githubusercontent.com/20448408/114285090-66407d00-9a22-11eb-9b73-d6b0041b5ecd.png)
> This error can be resolved by appending the list of imported modules to the \`imports' attribute.
> For instance: \`imports = [ ] ++ modules\`.
