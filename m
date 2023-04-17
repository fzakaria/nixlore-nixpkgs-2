From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] staging-next-22.11 - iteration 7 - 2023-04-13
Date: Mon, 17 Apr 2023 17:06:31 +0000
Message-ID: <226003.c1511758380@nixpkgs.nixlore.dev>
In-Reply-To: <226003@nixpkgs.nixlore.dev>
References: <226003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226003#issuecomment-1511758380
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose `sed -e 's@.*"/html/body/div/table/tr/th".*@//&@' -i sw/qa/extras/htmlexport/htmlexport.cxx` might work, but I am not going to build LibreOffice locally any time soon…

(it should basically make the useful part of the body of `DECLARE_HTMLEXPORT_TEST(testReqIfTable, "reqif-table.xhtml")` commented out in that file)
