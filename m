From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 23:25:47 +0000
Message-ID: <94610.c674591742@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-674591742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

olcDbDirectory should be optional https://github.com/Mic92/nixpkgs/commit/254ff5f5dde160c243cab8d9a93d591613c961eb For example the monitoring database does not allow this setting.
