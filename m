From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ganttproject-bin: 2.8.10 -> 3.1.31
Date: Tue, 26 Jul 2022 16:38:24 +0000
Message-ID: <158757.c1195718289@nixpkgs.nixlore.dev>
In-Reply-To: <158757@nixpkgs.nixlore.dev>
References: <158757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158757#issuecomment-1195718289
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay,
Quote from [Release page on github](https://github.com/bardsoftware/ganttproject/releases/tag/ganttproject-3.2.3200)
>GanttProject requires Java Runtime version 11+ with JavaFX modules. It has been developed and tested with BellSoft Liberica Java 11 which is the recommended Java Runtime. However, it appears to run fine with Java 17 as well, and most likely will run with any other version of Java Runtime which is greater than 11 and includes JavaFX modules.

Which means it will probably work on jre17, however it could also mean that any other version than 11 is tested. So use jre11 is kind required otherwise it may introduce unstability.
