From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sun, 28 Feb 2021 12:15:45 +0000
Message-ID: <112972.c787443042@nixpkgs.nixlore.dev>
In-Reply-To: <112972@nixpkgs.nixlore.dev>
References: <112972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972#issuecomment-787443042
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but I cant find where you addressed a couple of them, could you please point me to there? Especially i have trouble finding your reaction on the following points:

- botamusique: `buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.
- botamusique: `installPhase` should probably contain `runHook preInstall` and `runHook postInstall.`
- pyradios: Zero tests run by pytest got detected
