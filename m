From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Wed, 18 May 2022 12:47:47 +0000
Message-ID: <173439.r976888737@nixpkgs.nixlore.dev>
In-Reply-To: <173439@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#pullrequestreview-976888737
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good in general. It is changelog-worthy since some backends were dropped and I know that a lot of people (not necessarily NixOS-people) use hdb.

Example:
> openldap (and therefore the slapd LDAP server) were updated to version 2.6.2. This update contains backwards-incompatible changes, namely the removal of the bdb, hdb, ndb, and shell backends in slapd
