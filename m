From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: 15.0.1 -> 20.0.0, enable javaFX and webkit
Date: Fri, 23 Jun 2023 11:14:47 +0000
Message-ID: <239254.c1604131258@nixpkgs.nixlore.dev>
In-Reply-To: <239254@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254#issuecomment-1604131258
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg error seems to be related to the darwin package, but both scenebuilder and scenic-view are marked as broken on darwin :thinking: Are the override attributes evaluated before broken is evaluated? I don't know what else I could do to make offborg not evaluate this on darwin, maybe someone with more offborg/openjdk/darwin experience can weigh in here? I'll try to investigate some more later, there's other packages using `enableJavaFx = true;` they'll have to solve or suppress the same problem somehow .
