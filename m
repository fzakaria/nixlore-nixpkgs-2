From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apache-airflow: 2.5.0 -> 2.5.1
Date: Tue, 09 May 2023 21:38:07 +0000
Message-ID: <214565.c1540925076@nixpkgs.nixlore.dev>
In-Reply-To: <214565@nixpkgs.nixlore.dev>
References: <214565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214565#issuecomment-1540925076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One option would be to add separate versions of these dependencies within apache-airflow, similar to what we do for home-assistant. Since airflow is often used as a standalone server process this might be to too terrible.

Where do we do what exactly for Home Assistant?

Home Assistant is in a different boat, since it uses `buildPythonApplication` and is outside the python package set. That is something I've recommended to the airflow maintainers on multiple occasions over the years. That would allow more individualized dependency management.
