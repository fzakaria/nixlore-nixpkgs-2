From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add additional hook configuration options
Date: Sat, 04 Mar 2023 17:47:59 +0000
Message-ID: <217908.c1454819430@nixpkgs.nixlore.dev>
In-Reply-To: <217908@nixpkgs.nixlore.dev>
References: <217908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217908#issuecomment-1454819430
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you see any value in adding this?
> 
> The gain is more type-safety, the loss is more options to keep in sync with upstream. See [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count). I don't really have an opinion here.
> 
> > making `freeFormType` more discoverable
> 
> I don't think there's anything planned, but in this case looking at the [services.webhook.hooks](https://search.nixos.org/options?channel=unstable&show=services.webhook.hooks&from=0&size=50&sort=alpha_asc&type=packages&query=webhook) option itself should be enough to tell you its type and that it accepts things that aren't module options.

I think we may as well close this- hopefully others can discover `freeFormType` more easily.
