From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Updated op-vscode from 1.0.0 to 1.0.1
Date: Wed, 27 Jul 2022 11:04:38 +0000
Message-ID: <182483.c1196585177@nixpkgs.nixlore.dev>
In-Reply-To: <182483@nixpkgs.nixlore.dev>
References: <182483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182483#issuecomment-1196585177
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still failing. I think you forgot to add "with lib;" at meta field.

Certify to build the package every time you change it. So you can pick-up all these errors early.
