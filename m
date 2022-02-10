From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.64.0 -> 1.64.1
Date: Thu, 10 Feb 2022 07:50:02 +0000
Message-ID: <158775.r878441330@nixpkgs.nixlore.dev>
In-Reply-To: <158775@nixpkgs.nixlore.dev>
References: <158775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158775#pullrequestreview-878441330
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Launches and works on x86_64-linux, probably fixes [CVE-2022-21991](https://github.com/microsoft/vscode/issues/142541) (https://github.com/microsoft/vscode/releases/tag/1.64.1 says this is addressed) though I cannot find the change in https://github.com/microsoft/vscode/compare/1.64.0...1.64.1 or https://github.com/microsoft/vscode/compare/1.64.0...release/1.64 so far.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
