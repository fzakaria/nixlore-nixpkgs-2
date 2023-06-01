From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme.defaults.dnsProvider is not actually used as a default
Date: Thu, 01 Jun 2023 18:48:22 +0000
Message-ID: <210807.c1572601774@nixpkgs.nixlore.dev>
In-Reply-To: <210807@nixpkgs.nixlore.dev>
References: <210807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210807#issuecomment-1572601774
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thank you very much!


On 28 May 2023 at 02:02 -0700, Lucas Savva ***@***.***>, wrote:
> > Is there any update on this issue? I am encountering it as well.
> The solution for now is to set your virtualHost's acmeRoot to null. I'm considering other solutions beyond just adding a warning, such as maybe checking if the default dnsProvider is set. Unfortunately there are very few solutions that wouldn't be potentially breaking changes for other users.
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you commented.Message ID: ***@***.***>
