From: "Isomorph70" <Isomorph70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foomatic-db-engine missing database
Date: Thu, 08 Jun 2023 20:12:56 +0000
Message-ID: <236450.c1583275411@nixpkgs.nixlore.dev>
In-Reply-To: <236450@nixpkgs.nixlore.dev>
References: <236450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236450#issuecomment-1583275411
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, still get an error.

[nix-shell:~/printer]$ echo $FOOMATICDB
/home/shs/printer/foomatic-db/share/foomatic/db/

[nix-shell:~/printer]$ foomatic-ppd-to-xml usr/share/cups/model/FujiXerox/en/FX_DocuPrint_C525_A_AP.ppd 
PPD file usr/share/cups/model/FujiXerox/en/FX_DocuPrint_C525_A_AP.ppd
No Foomatic database present!
