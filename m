From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: 3.38.1 -> 3.38.2
Date: Sun, 06 Dec 2020 15:05:24 +0000
Message-ID: <106066.c739515354@nixpkgs.nixlore.dev>
In-Reply-To: <106066@nixpkgs.nixlore.dev>
References: <106066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106066#issuecomment-739515354
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/mutter/3.38/mutter-3.38.2.news) look okay:

> 3.38.2
> ======
> * Fix unwanted position changes on window resize [Jonas Å., Olivier, Robert; [!1477](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1477), [!1495](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1495)]
> * Fix _NET_WM_FRAME_DRAWN timestamps [Jonas Å.; [!1494](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1494)]
> * Fix missed redraws of newly-mapped actors [Jonas D.; [!1366](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1366), [#1494](https://gitlab.gnome.org/GNOME/mutter/issues/1494)]
> * (Temporarily) make Xwayland listen on abstract namespace socket again [James; [!1508](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1508)]
> * Fix tiling to the correct monitor [Florian; [#1389](https://gitlab.gnome.org/GNOME/mutter/issues/1389)]
> * Fix background artifacts in magnifier [Daniel; [#1480](https://gitlab.gnome.org/GNOME/mutter/issues/1480)]
> * Fix monitor tiling support on X11 [Jonas Å.; [#1524](https://gitlab.gnome.org/GNOME/mutter/issues/1524)]
> * Fix device configuration not being picked up on X11 [Carlos; [!1553](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1553)]
> * Improve compatibility with Qt's wayland support [Jonas Å.; [!1559](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1559)]
> * Support tagging devices as primary GPU via udev [Jonas Å.; [!1562](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1562)]
> * Fix size hints with CSD [Christian, Olivier; [!1595](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1595)]
> * Do not disable the X Security extension by default [Olivier; [!1600](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1600)]
> * Fix unresponsive input after screen blank [Simon; [!1602](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1602)]
> * Improve tablet-mode-switch support [Hans; [!1610](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1610)]
> * Plugged memory leaks [Ray; [!1225](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1225)]
> * Fixed crashes [Olivier, Robert, Jonas Å., Florian Z., Simon; [!1529](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1529), [!1534](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1534), [#1521](https://gitlab.gnome.org/GNOME/mutter/issues/1521), [!1563](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1563), [!1606](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1606), [!1608](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1608), [!1609](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1609)]
> * Misc. bug fixes and cleanups [Bastien, Jonas Å., Carlos, Olivier, Robert, Daniel; [!1103](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1103), [#1490](https://gitlab.gnome.org/GNOME/mutter/issues/1490), [#1449](https://gitlab.gnome.org/GNOME/mutter/issues/1449), [!1574](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1574), [!1468](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1468), [!1565](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1565), [!1572](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1572), [!983](https://gitlab.gnome.org/GNOME/mutter/merge_requests/983), [!1597](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1597), [!1596](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1596), [!1613](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1613)]
> 
> Contributors:
>   Jonas Dreßler, Olivier Fourdan, Carlos Garnacho, Hans de Goede,
>   James Henstridge, Robert Mader, Simon McVittie, Florian Müllner,
>   Bastien Nocera, Christian Rauch, Ray Strode, Daniel van Vugt, Florian Zwoch,
>   Jonas Ådahl
> 
> Translators:
>   Juliano de Souza Camargo [pt]
