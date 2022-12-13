From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Tue, 13 Dec 2022 23:35:06 +0000
Message-ID: <205080.c1350054758@nixpkgs.nixlore.dev>
In-Reply-To: <205080@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#issuecomment-1350054758
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> InvalidStateError: Failed to register a ServiceWorker: The document is in an invalid state.

Sounds like an existing issue, https://github.com/NixOS/nixpkgs/issues/188222

---

Hi @eadwu, looks like you just reverted some previous changes I pushed, if you don't wish this branch to be pushed do you mind fixing both the editorconfig error and the ofborg-eval error, and disable `Allow edits and access to secrets by maintainers` from this page?
