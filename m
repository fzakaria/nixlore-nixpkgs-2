From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Fri, 02 Jun 2023 13:53:15 +0000
Message-ID: <235081.c1573777544@nixpkgs.nixlore.dev>
In-Reply-To: <235081@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#issuecomment-1573777544
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my POV airflow requires overrides, because it cannot keep up with the pace of python-modules, which is not unusual. And in my opinion, having the possibility to manage overrides is the only way to keep it working consistently. That is something we cannot offer in python-modules. For example home-assistant currently uses 23 overrides for one or another reason, and they are what makes maintaining it in nixpkgs possible.
