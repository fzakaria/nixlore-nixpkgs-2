From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra Maintenance
Date: Mon, 17 Jan 2022 19:52:16 +0000
Message-ID: <155406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155406
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This morning I deployed a change to Hydra which [changed how the builds table relates to projects and jobsets](https://github.com/NixOS/hydra/pull/1093). This went well. To complete the maintenance, I'm running a `vacuum full builds` to prune a significant amount of data from the database.

In testing, this took just under one hour.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155406
