From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: mark broken as the library / binary doesn't work
Date: Fri, 11 Nov 2022 23:18:44 +0000
Message-ID: <200748.c1312260153@nixpkgs.nixlore.dev>
In-Reply-To: <200748@nixpkgs.nixlore.dev>
References: <200748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200748#issuecomment-1312260153
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking with
root://eospublic.cern.ch//eos/opendata/cms/Run2011A/ElectronHad/AOD/12Oct2013-v1/20001/001F9231-F141-E311-8F76-003048F00942.root
on both Debian's `xrootd-client` and Nixpkgs's `xrootd`, it can be confirmed that the latter will still fail even if the file the URI points to is publicly available.

Cc: @veprbl
