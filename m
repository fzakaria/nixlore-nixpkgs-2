From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openldap fails to start in certain configurations, missing /run/slapd folder
Date: Wed, 31 May 2023 23:48:39 +0000
Message-ID: <207878.c1571103535@nixpkgs.nixlore.dev>
In-Reply-To: <207878@nixpkgs.nixlore.dev>
References: <207878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207878#issuecomment-1571103535
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenLDAP in NixOS 22.11 uses /run/openldap, not /run/slapd.
