From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Fri, 06 Nov 2020 15:41:59 +0000
Message-ID: <102594.c723147931@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-723147931
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Nope, it was something different:
```
unpacking source archive /nix/store/94gaa32fbdxgp10fgbimsrhcg8zy6gin-Lekton.zip
qgnomeplatformdecoration.cpp: In member function 'virtual void QGnomePlatformDecoration::paint(QPaintDevice*)':
qgnomeplatformdecoration.cpp:206:18: error: aggregate 'QPainterPath borderRect' has incomplete type and cannot be defined
  206 |     QPainterPath borderRect;
      |                  ^~~~~~~~~~
qgnomeplatformdecoration.cpp:215:18: error: aggregate 'QPainterPath roundedRect' has incomplete type and cannot be defined
  215 |     QPainterPath roundedRect;
      |                  ^~~~~~~~~~~
qgnomeplatformdecoration.cpp:226:18: error: aggregate 'QPainterPath borderPath' has incomplete type and cannot be defined
  226 |     QPainterPath borderPath;
      |                  ^~~~~~~~~~
qgnomeplatformdecoration.cpp:293:22: error: aggregate 'QPainterPath path' has incomplete type and cannot be defined
  293 |         QPainterPath path;
      |                      ^~~~
qgnomeplatformdecoration.cpp:312:26: error: aggregate 'QPainterPath path' has incomplete type and cannot be defined
  312 |             QPainterPath path;
      |                          ^~~~
qgnomeplatformdecoration.cpp:335:26: error: aggregate 'QPainterPath path' has incomplete type and cannot be defined
  335 |             QPainterPath path;
      |                          ^~~~
qgnomeplatformdecoration.cpp: In member function 'bool QGnomePlatformDecoration::updateButtonHoverState(Button)':
qgnomeplatformdecoration.cpp:553:62: warning: unused parameter 'hoveredButton' [-Wunused-parameter]
  553 | bool QGnomePlatformDecoration::updateButtonHoverState(Button hoveredButton)
      |                                                       ~~~~~~~^~~~~~~~~~~~~
unpacking source archive /nix/store/7s4w7hpgkrivlgd5c6101vb9c2mk5w08-LiberationMono.zip
[ 4 of 28] Compiling General.Template ( src/General/Template.hs, dist/build/General/Template.o )
make[1]: *** [Makefile:474: qgnomeplatformdecoration.o] Error 1
make[1]: Leaving directory '/build/source/decoration'
make: *** [Makefile:74: sub-decoration-make_first] Error 2
builder for '/nix/store/j8jq717f0vm4f1554bym9qy1hz4fh0l4-qgnomeplatform-0.6.1.drv' failed with exit code 2
```
