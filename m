From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cachix-agent: properly handle not restarting the service
Date: Wed, 29 Jun 2022 22:18:09 +0000
Message-ID: <179634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179634
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed a bug that would otherwise trigger:



reloading the following units: cachix-agent.service
Failed to reload cachix-agent.service: Job type reload is not applicable for unit cachix-agent.service.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179634
base-commit: 5414474dce337af9dec0388e8a0768474a6ac5a3
