From: "rtldg" <rtldg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Explain how to set password-less logins.
Date: Sat, 04 Jul 2020 08:54:26 +0000
Message-ID: <92240.c653740926@nixpkgs.nixlore.dev>
In-Reply-To: <92240@nixpkgs.nixlore.dev>
References: <92240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92240#issuecomment-653740926
X-GitHub-Login: rtldg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke building from master for me
```
building '/nix/store/gspx169xvvncafpniw73kvk7j4bnqyjx-options-docbook.xml.drv'...
intermediate.xml:70793: parser error : error parsing attribute name
<option>users.users.<name?>.password</option>.
...
```
Replacing `<name?>` with `&lt;name?&gt;` fixed it
