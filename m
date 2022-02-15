From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Tue, 15 Feb 2022 15:46:21 +0000
Message-ID: <160102.c1040432573@nixpkgs.nixlore.dev>
In-Reply-To: <160102@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#issuecomment-1040432573
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 40%] Linking CXX shared module libXrdCksCalczcrc32-5.so
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:345:25: error: no member named 'ticket_flags' in 'krb5_creds'
           if (!(Creds->ticket_flags & TKT_FLG_FORWARDABLE))
                 ~~~~~  ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:345:40: error: use of undeclared identifier 'TKT_FLG_FORWARDABLE'
           if (!(Creds->ticket_flags & TKT_FLG_FORWARDABLE))
                                       ^
[ 40%] Built target XrdCksCalczcrc32-5
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:501:43: error: no member named 'enc_part2' in 'krb5_ticket'
                                  Ticket->enc_part2->client,
                                  ~~~~~~  ^
[ 40%] Building CXX object src/CMakeFiles/XrdServer.dir/XrdXrootd/XrdXrootdPgwBadCS.cc.o
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:801:38: error: use of undeclared identifier 'krb5_princ_component'
                                     krb5_princ_component(krb_context, krb_principal, 0),
                                     ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:828:42: error: no member named 'enc_part2' in 'krb5_ticket'
                                 Ticket->enc_part2->client)))
                                 ~~~~~~  ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:860:14: error: no member named 'addrtype' in 'HostAddress'
       ipadd.addrtype = ADDRTYPE_INET6;
       ~~~~~ ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:860:25: error: use of undeclared identifier 'ADDRTYPE_INET6'
       ipadd.addrtype = ADDRTYPE_INET6;
                        ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:861:14: error: no member named 'length' in 'HostAddress'
       ipadd.length = sizeof(ip->sin6_addr);
       ~~~~~ ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:862:14: error: no member named 'contents' in 'HostAddress'
       ipadd.contents = (krb5_octet *)&ip->sin6_addr;
       ~~~~~ ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:862:26: error: use of undeclared identifier 'krb5_octet'
       ipadd.contents = (krb5_octet *)&ip->sin6_addr;
                         ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:862:38: error: expected expression
       ipadd.contents = (krb5_octet *)&ip->sin6_addr;
                                     ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:865:14: error: no member named 'addrtype' in 'HostAddress'
       ipadd.addrtype = ADDRTYPE_INET;
       ~~~~~ ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:865:25: error: use of undeclared identifier 'ADDRTYPE_INET'
       ipadd.addrtype = ADDRTYPE_INET;
                        ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:866:14: error: no member named 'length' in 'HostAddress'
       ipadd.length = sizeof(ip->sin_addr);
       ~~~~~ ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:867:14: error: no member named 'contents' in 'HostAddress'
       ipadd.contents = (krb5_octet *)&ip->sin_addr;
       ~~~~~ ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:867:26: error: use of undeclared identifier 'krb5_octet'
       ipadd.contents = (krb5_octet *)&ip->sin_addr;
                         ^
/tmp/nix-build-xrootd-5.4.0.drv-0/source/src/XrdSeckrb5/XrdSecProtocolkrb5.cc:867:38: error: expected expression
       ipadd.contents = (krb5_octet *)&ip->sin_addr;
                                     ^
17 errors generated.
make[2]: *** [src/CMakeFiles/XrdSeckrb5-5.dir/build.make:76: src/CMakeFiles/XrdSeckrb5-5.dir/XrdSeckrb5/XrdSecProtocolkrb5.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1138: src/CMakeFiles/XrdSeckrb5-5.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
