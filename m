From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: 1.176.0 -> 1.183.0
Date: Mon, 02 Jan 2023 21:49:19 +0000
Message-ID: <202881.c1369230824@nixpkgs.nixlore.dev>
In-Reply-To: <202881@nixpkgs.nixlore.dev>
References: <202881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202881#issuecomment-1369230824
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should remove the following block from `atsynedit/atsynedit_package.lpk`:
```
      <Other>
        <CustomOptions Value="-dGTK2_IME_CODE"/>
        <OtherDefines Count="1">
          <Define0 Value="GTK2_IME_CODE"/>
        </OtherDefines>
      </Other>
```
