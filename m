From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b4: loosen versions for request and dnspython
Date: Thu, 29 Apr 2021 10:57:16 +0000
Message-ID: <121118.c829134018@nixpkgs.nixlore.dev>
In-Reply-To: <121118@nixpkgs.nixlore.dev>
References: <121118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121118#issuecomment-829134018
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Apr 29, 2021 at 07:13:17AM +0200, Rouven Czerwinski wrote:
>@@ -11,7 +11,8 @@ python3Packages.buildPythonApplication rec {
>
>   preConfigure = ''
>     substituteInPlace setup.py \
>-      --replace 'requests~=2.24' 'requests~=2.25'
>+      --replace 'requests~=2.24.0' 'requests~=2.25' \
>+      --replace 'dnspython~=2.0.0' 'dnspython~=2.1'

LGTM

Reviewed-by: William Casarin ***@***.***>
