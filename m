From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inconsistent information about services.nginx.stateDir in 20.09 release notes
Date: Sat, 31 Oct 2020 19:19:02 +0000
Message-ID: <102211.c719976230@nixpkgs.nixlore.dev>
In-Reply-To: <102211@nixpkgs.nixlore.dev>
References: <102211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102211#issuecomment-719976230
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, actual information:
```
   <listitem>
     <para>
       Nginx web server now starting with additional sandbox/hardening options. By default, write access
       to <literal>/var/log/nginx</literal> and <literal>/var/cache/nginx</literal> is allowed. To allow writing to other folders,
       use <literal>systemd.services.nginx.serviceConfig.ReadWritePaths</literal>
       <programlisting>
systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
       </programlisting>
     </para>
   </listitem>
```
