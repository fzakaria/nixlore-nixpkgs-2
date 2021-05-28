From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb/gerbera: Add release note information for 21.03
Date: Fri, 28 May 2021 00:37:26 +0000
Message-ID: <100348.rc641075060@nixpkgs.nixlore.dev>
In-Reply-To: <100348.patch.45148899f471@nixpkgs.nixlore.dev>
References: <100348@nixpkgs.nixlore.dev> <100348.patch.45148899f471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100348#discussion_r641075060
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -707,6 +725,28 @@ environment.systemPackages = [
> [...]
> +       <literal>mediaDirectories</literal> allows the users to declare autoscan
> +       media directories from their nixos configuration:
> +       <programlisting>
> +       services.mediatomb.mediaDirectories = [
> +         { path = "/var/lib/mediatomb/pictures"; recursive = false; hidden-files = false; }
> +         { path = "/var/lib/mediatomb/audio"; recursive = true; hidden-files = false; }
> +       ];
> +       </programlisting>

```suggestion
       </programlisting>
     </para>
```
