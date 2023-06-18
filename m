From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.2.475 -> 1.3.450
Date: Sun, 18 Jun 2023 11:59:10 +0000
Message-ID: <228984.r1485057085@nixpkgs.nixlore.dev>
In-Reply-To: <228984@nixpkgs.nixlore.dev>
References: <228984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228984#pullrequestreview-1485057085
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now work as intended:

```
[nix-shell:~/.cache/nixpkgs-review/pr-228984]$ quarto check all

[✓] Checking versions of quarto binary dependencies...
      Pandoc version 2.19.2: OK
      Dart Sass version 1.63.3: OK
[✓] Checking versions of quarto dependencies......OK
[✓] Checking Quarto installation......OK
      Version: 1.3.361
      Path: /nix/store/yk89nkhdw0rfc9jyz0kv83adqpzynkrs-quarto-1.3.361/bin

(\) Checking basic markdown render....Could not find data file templates/styles.citations.html
[✓] Checking basic markdown render....OK

```

Reviewed-by: MrTarantoga <MrTarantoga@users.noreply.github.com>
