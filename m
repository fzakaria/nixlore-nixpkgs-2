From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: Update commit message format
Date: Fri, 05 Jun 2020 21:48:35 +0000
Message-ID: <89536.rc436179040@nixpkgs.nixlore.dev>
In-Reply-To: <89536.patch.ec3c0eecdc50@nixpkgs.nixlore.dev>
References: <89536@nixpkgs.nixlore.dev> <89536.patch.ec3c0eecdc50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89536#discussion_r436179040
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
> @@ -77,6 +77,11 @@ Additional information.
>            <command>firefox: 54.0.1 -> 55.0</command>
>           </para>
>          </listitem>
> +        <listitem>
> +         <para>
> +          <command>onedrive: 2.3.13 ->! 2.4.2 (Notice the exclamation mark to be used when an update requires user intervention</command>

I personally think that this syntax rather weird to read. How about sth like this: `package: 1.0.0 -> 2.0.0 (breaking)` (including further explanation in the release-notes and/or the commit-message)?

Apart from that, I'd suggest to gain more community feedback on this by e.g opening a Discourse thread.
