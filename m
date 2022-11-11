From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: mark broken as the library / binary doesn't work
Date: Fri, 11 Nov 2022 20:09:44 +0000
Message-ID: <200748.c1312154763@nixpkgs.nixlore.dev>
In-Reply-To: <200748@nixpkgs.nixlore.dev>
References: <200748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200748#issuecomment-1312154763
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we shouldn't mark it as broken, as it is still useful to download publicly-available datasets. It's just the authentication handler that fails.

~Example usage:~
```
xrdcp root://eospublic.cern.ch//eos/opendata/cms/Run2012C/VBF1Parked/AOD/22Jan2013-v1/20000/002823AC-A079-E211-A847-00259059649C.root ./
```
~The above dataset is randomly picked up from the https://opendata.cern.ch/record/6051~
