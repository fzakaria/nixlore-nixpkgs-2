From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailhog: fix --version output
Date: Thu, 04 Mar 2021 14:28:48 +0000
Message-ID: <115061.r604159306@nixpkgs.nixlore.dev>
In-Reply-To: <115061@nixpkgs.nixlore.dev>
References: <115061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115061#pullrequestreview-604159306
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

-----

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/asmwhsx3l00xaiiy500chmdxkcvnwfsk-MailHog-1.0.1	   44532504
/nix/store/4vy86hskfg25g7k9grw2vi4fvcpw379g-MailHog-1.0.1	   43939880
```

Reviewed-by: jojosch <jojosch@users.noreply.github.com>
