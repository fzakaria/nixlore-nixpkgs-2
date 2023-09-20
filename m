From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Wed, 20 Sep 2023 17:56:36 +0000
Message-ID: <245923.r1636211687@nixpkgs.nixlore.dev>
In-Reply-To: <245923@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#pullrequestreview-1636211687
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks mostly good, however I noticed the following mistakes:

1. allowedCN should be an list of strings instead of an attrSet
2. CA Certificate File is a required option (no default defined), so it makes no sence to put it behing optional keyword
3. path of CA Certificate File was not in a string (quotes missing)
