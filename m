From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] home-assistant: 2023.9.3 -> 2023.10.0
Date: Thu, 05 Oct 2023 03:11:56 +0000
Message-ID: <259083.c1747969730@nixpkgs.nixlore.dev>
In-Reply-To: <259083@nixpkgs.nixlore.dev>
References: <259083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259083#issuecomment-1747969730
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pyenphase fails due to syrupy update, which I picked from staging-next, so it will break either way.
- airzone_cloud and matrix component tests were missing undeclared test dependencies
- rpi_power component tests just flaky
- bmw_connected_drive component tests fail snapshot tests
