From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: delete
Date: Wed, 28 Oct 2020 18:23:08 +0000
Message-ID: <100495.r518963524@nixpkgs.nixlore.dev>
In-Reply-To: <100495@nixpkgs.nixlore.dev>
References: <100495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100495#pullrequestreview-518963524
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Removing the module options would need an entry in `nixos/doc/manual/release-notes/rl-2103.xml` under "Backward incompatibilities" in the form of
``` xml
<listitem>
    <para>
    <package>riak-cs</package> package removed along with <varname>services.riak-cs</varname> module.
    </para>
</listitem>
<listitem>
    <para>
    <package>stanchion</package> package removed along with <varname>services.stanchion</varname> module.
    </para>
</listitem>
```

Reviewed-by: berbiche <berbiche@users.noreply.github.com>
