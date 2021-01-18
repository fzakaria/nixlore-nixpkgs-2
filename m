From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: Update commit message format
Date: Mon, 18 Jan 2021 12:01:37 +0000
Message-ID: <89536.rc559518124@nixpkgs.nixlore.dev>
In-Reply-To: <89536.patch.ec3c0eecdc50@nixpkgs.nixlore.dev>
References: <89536@nixpkgs.nixlore.dev> <89536.patch.ec3c0eecdc50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89536#discussion_r559518124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
> @@ -59,7 +59,7 @@
>       Format the commit in a following way:
>      </para>
>  <programlisting>
> -(pkg-name | nixos/&lt;module>): (from -> to | init at version | refactor | etc)
> +	(pkg-name | nixos/&lt;module>): (from -> to | from ->! breaking_update_to | init at version | refactor | etc)

Don't mix tabs and spaces.
