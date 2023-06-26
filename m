From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 26 Jun 2023 10:36:28 +0000
Message-ID: <225513.c1607184378@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1607184378
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try without any extraneous Julia depots? Plotting has always worked fine for me.

Given that `gksqt` doesn't find dynamic libraries (see screenshot in a previous comment) it fails anyway

![image](https://github.com/NixOS/nixpkgs/assets/7670450/d0f78cf1-ba91-4848-bc35-d0c863d3afe4)

Are you testing running Julia in a shell or within VSCode? Note that the latter uses an FHS visible to child processes.
