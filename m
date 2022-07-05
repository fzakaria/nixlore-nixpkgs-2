From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.lucperkins.vrl-vscode: init at 0.1.4
Date: Tue, 05 Jul 2022 18:09:03 +0000
Message-ID: <180266.c1175348864@nixpkgs.nixlore.dev>
In-Reply-To: <180266@nixpkgs.nixlore.dev>
References: <180266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180266#issuecomment-1175348864
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you complete the meta field?
```
  meta = with lib; {
          description = "VS Code extension for Vector Remap Language (VRL)";
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=lucperkins.vrl-vscode";
          homepage = "https://github.com/lucperkins/vrl-vscode";
          maintainers = with maintainers; [ ];
  };
```
Consider adding yourself as maintainer to be notified on updates to test it.
