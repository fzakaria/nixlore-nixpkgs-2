From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains IDE's segfault whith font ligatures enabled
Date: Tue, 13 Apr 2021 10:39:34 +0000
Message-ID: <119308.c818635894@nixpkgs.nixlore.dev>
In-Reply-To: <119308@nixpkgs.nixlore.dev>
References: <119308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119308#issuecomment-818635894
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to pinpoint the problem. After a full reset everything works again. Going to Editor > Font and selecting "Enable font ligatures" immediately crashes it. I have opened a report with JetBrains for this issue: https://youtrack.jetbrains.com/issue/IDEA-266768
