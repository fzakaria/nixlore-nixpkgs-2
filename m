From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Tue, 28 Jul 2020 23:57:40 +0000
Message-ID: <94022.c665353305@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#issuecomment-665353305
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Jul 28, 2020, 19:16 Florian Klink <notifications@github.com> wrote:

> IMHO we should follow that logic, and keep the NixOS module code simple.
> Previously, we had some error-prone "if hostname is a fqdn, do this, else
> do that" logic in multiple places (and hadn't it in some others).
> I was also using the FQDN as hostname, and it broke in other places (and
> required quirky workarounds).
>
What did break and what were those workarounds? Having read the linked
systemd issue I am still not convinced of what you are arguing for.

>
