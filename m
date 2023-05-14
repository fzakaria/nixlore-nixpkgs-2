From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certipy: fix build with pyasn1 0.5.0
Date: Sun, 14 May 2023 21:01:47 +0000
Message-ID: <231903.c1547000704@nixpkgs.nixlore.dev>
In-Reply-To: <231903@nixpkgs.nixlore.dev>
References: <231903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231903#issuecomment-1547000704
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231903` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- privacyidea
- privacyidea.dist
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-ldapauthenticator.dist
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-ldapauthenticator.dist

  72 packages built:

- adenum
- apachetomcatscanner
- apachetomcatscanner.dist
- certipy
- certipy.dist
- coercer
- coercer.dist
- crackmapexec
- crackmapexec.dist
- enum4linux-ng
- enum4linux-ng.dist
- erosmb
- erosmb.dist
- kerbrute
- kerbrute.dist
- ldapdomaindump (python310Packages.ldapdomaindump)
- ldapdomaindump.dist (python310Packages.ldapdomaindump.dist)
- ldapmonitor
- ldeep
- ldeep.dist
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- mitmproxy (python310Packages.mitmproxy)
- mitmproxy.dist (python310Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python310Packages.impacket
- python310Packages.impacket.dist
- python310Packages.ldap3
- python310Packages.ldap3.dist
- python310Packages.lsassy
- python310Packages.lsassy.dist
- python310Packages.masky
- python310Packages.masky.dist
- python310Packages.ms-active-directory
- python310Packages.ms-active-directory.dist
- python310Packages.patator
- python310Packages.patator.dist
- python310Packages.pywerview
- python310Packages.pywerview.dist
- python310Packages.sectools
- python310Packages.sectools.dist
- python311Packages.impacket
- python311Packages.impacket.dist
- python311Packages.ldap3
- python311Packages.ldap3.dist
- python311Packages.ldapdomaindump
- python311Packages.ldapdomaindump.dist
- python311Packages.lsassy
- python311Packages.lsassy.dist
- python311Packages.masky
- python311Packages.masky.dist
- python311Packages.mitmproxy
- python311Packages.mitmproxy.dist
- python311Packages.ms-active-directory
- python311Packages.ms-active-directory.dist
- python311Packages.patator
- python311Packages.patator.dist
- python311Packages.pywerview
- python311Packages.pywerview.dist
- python311Packages.sectools
- python311Packages.sectools.dist
- smbmap
- smbmap.dist
- smbscan
- social-engineer-toolkit
- wapiti
- wapiti.dist
