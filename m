From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Fri, 21 Apr 2023 08:21:35 +0000
Message-ID: <216230.rc1173478894@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1173478894
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -42,6 +42,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [QDMR](https://dm3mat.darc.de/qdmr/), a GUI application and command line tool for programming DMR radios [programs.qdmr](#opt-programs.qdmr.enable)
>  
> +- [vault-agent](https://developer.hashicorp.com/vault/docs/agent), a client-side daemon that can be used to perform some @hashicorp Vault functionality automatically. [services.vault-agent](#opt-services.vault-agent.instances._name_.enable).
> +
> +- [consul-template](https://developer.hashicorp.com/vault/docs/agent), a template rendering, notifier, and supervisor for @hashicorp Consul and Vault data. [services.consul-template](#opt-services.consul-template.instances._name_.enable).
> +

```suggestion
- [consul-template](https://github.com/hashicorp/consul-template/), a template rendering, notifier, and supervisor for HashiCorp Consul and Vault data. Available as [services.consul-template](#opt-services.consul-template.instances).

- [vault-agent](https://developer.hashicorp.com/vault/docs/agent), a template rendering and API auth proxy for HashiCorp Vault, similar to `consul-template`. Available as [services.vault-agent](#opt-services.vault-agent.instances).
```
