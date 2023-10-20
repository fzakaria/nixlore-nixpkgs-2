From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcd: init at 0.15.2
Date: Fri, 20 Oct 2023 08:22:28 +0000
Message-ID: <259612.c1772295361@nixpkgs.nixlore.dev>
In-Reply-To: <259612@nixpkgs.nixlore.dev>
References: <259612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259612#issuecomment-1772295361
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that upstream all the dependencies are submodules — why fetch them individually rather than using `fetchSubmodules = true`?
