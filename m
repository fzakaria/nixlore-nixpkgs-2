From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2020.04.29 -> 2021.04.21
Date: Mon, 28 Jun 2021 12:09:59 +0000
Message-ID: <128495.c869630176@nixpkgs.nixlore.dev>
In-Reply-To: <128495@nixpkgs.nixlore.dev>
References: <128495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128495#issuecomment-869630176
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --color -r wireless-regdb-2021.04.21/db.txt wireless-regdb-2020.04.29/db.txt
377,378c377
< #    Resolución 98- 2019 Reglamento de Redes Inalámbricas:
< # https://www.mincom.gob.cu/sites/default/files/marcoregulatorio/r_98-19_reglamento_redes_inalambricas.pdf
---
> # Resolución 127- 2011 Reglamento de Banda de frecuencias de 2,4 GHz.
381,383d379
< 	(5150 - 5350 @ 80), (200 mW), NO-IR, NO-OUTDOOR
< 	(5470 - 5725 @ 80), (250 mW), NO-IR
< 	(5725 - 5850 @ 80), (200 mW)
523d518
< # https://www.tra.gov.eg/en/industry/importing-of-equipment/Pages/Regulations-for-use-of-Wireless-Networks-Devices.aspx
525,527c520,522
< 	(2402 - 2483.5 @ 40), (20)
< 	(5150 - 5250 @ 80), (23), NO-OUTDOOR, AUTO-BW, wmmrule=ETSI
< 	(5250 - 5330 @ 80), (20), NO-OUTDOOR, DFS, AUTO-BW, wmmrule=ETSI
---
> 	(2402 - 2482 @ 40), (20)
> 	(5170 - 5250 @ 40), (20)
> 	(5250 - 5330 @ 40), (20), DFS
534c529
< # ES: https://avancedigital.mineco.gob.es/espectro/Paginas/cnaf.aspx
---
> # ES: https://avancedigital.gob.es/espectro/Paginas/cnaf.aspx
600c595
< 	(5470 - 5730 @ 160), (500 mW), DFS, wmmrule=ETSI
---
> 	(5470 - 5725 @ 160), (500 mW), DFS, wmmrule=ETSI
602c597
< 	(5725 - 5875 @ 80), (100 mW), DFS
---
> 	(5725 - 5875 @ 80), (25 mW)
701,702c696,697
< 	(5150 - 5250 @ 80), (200 mW), AUTO-BW, wmmrule=ETSI
< 	(5250 - 5350 @ 80), (200 mW), DFS, AUTO-BW, wmmrule=ETSI
---
> 	(5150 - 5250 @ 80), (200 mW), NO-OUTDOOR, AUTO-BW, wmmrule=ETSI
> 	(5250 - 5350 @ 80), (100 mW), NO-OUTDOOR, DFS, AUTO-BW, wmmrule=ETSI
879,880c874,875
< # http://adilet.zan.kz/rus/docs/V1500010730
< # http://adilet.zan.kz/rus/docs/V1500010375
---
> # http://mic.gov.kz/sites/default/files/pages/pravila_prisvoeniya_polos_chastot_no34.pdf
> # http://adilet.zan.kz/rus/docs/P000001379_
882,883c877,878
< 	(2400 - 2483.5 @ 40), (20)
< 	(5150 - 5250 @ 80), (23), NO-OUTDOOR, AUTO-BW
---
> 	(2402 - 2482 @ 40), (20)
> 	(5150 - 5250 @ 80), (20), NO-OUTDOOR, AUTO-BW
885,887c880
< 	(5470 - 5725 @ 160), (20), NO-OUTDOOR, DFS
< 	(5725 - 5850 @ 80), (20), NO-OUTDOOR
< 	(57000 - 66000 @ 2160), (40)
---
> 	(5470 - 5725 @ 80), (20), NO-OUTDOOR, DFS
1253,1254d1245
< 	# https://fab.gov.pk/type-approval/
< 	# https://pta.gov.pk/media/Pakistan_Table_of_Frequency_Allocations.pdf
1256c1247
< 	(5725 - 5875 @ 80), (30)
---
> 	(5735 - 5835 @ 80), (30)
1555,1560c1546,1552
< # Source: https://zakon.rada.gov.ua/laws/show/z0201-15#n48
< # Although it is allowed to use up to 250 mW for some 5 GHz frequency ranges,
< # all of them are limited to 100 mW for IEEE 802.11n and IEEE 802.11ac.
< # 2.4 GHz band channels can be used outdoors when some requirements are met.
< # 5 GHz band channels must be used only indoors in some cases. They are neither
< # permitted nor denied outdoors in others.
---
> # Source:
> # #914 / 06 Sep 2007: http://www.ucrf.gov.ua/uk/doc/nkrz/1196068874
> # #1174 / 23 Oct 2008: http://www.nkrz.gov.ua/uk/activities/ruling/1225269361
> # (appendix 8)
> # Listed 5GHz range is a lowest common denominator for all related
> # rules in the referenced laws. Such a range is used because of
> # disputable definitions there.
1562,1566c1554,1558
< 	(2400 - 2483.5 @ 40), (100 mW), NO-OUTDOOR
< 	(5150 - 5250 @ 80), (100 mW), NO-OUTDOOR, AUTO-BW, wmmrule=ETSI
< 	(5250 - 5350 @ 80), (100 mW), DFS, NO-OUTDOOR, AUTO-BW, wmmrule=ETSI
< 	(5470 - 5725 @ 160), (100 mW), DFS, NO-OUTDOOR, wmmrule=ETSI
< 	(5725 - 5850 @ 80), (100 mW), NO-OUTDOOR
---
> 	(2400 - 2483.5 @ 40), (20), NO-OUTDOOR
> 	(5150 - 5250 @ 80), (20), NO-OUTDOOR, AUTO-BW
> 	(5250 - 5350 @ 80), (20), DFS, NO-OUTDOOR, AUTO-BW
> 	(5490 - 5670 @ 160), (20), DFS
> 	(5735 - 5835 @ 80), (20)
1568c1560
< 	(57000 - 66000 @ 2160), (40 mW), NO-OUTDOOR
---
> 	(57000 - 66000 @ 2160), (40)
1579,1582d1570
< # Channels 12 and 13 are not forbidden, but are not normally used with full
< # power in order to avoid any potential interference in the adjacent restricted
< # frequency band, 2,483.5–2,500 MHz which is subject to strict emission limits
< # set out in 47 CFR § 15.205. TODO: reenable and specify a safe TX power here.
1584c1572
< 	(2400 - 2472 @ 40), (30)
---
> 	(2400 - 2483.5 @ 40), (30)
diff --color -r wireless-regdb-2021.04.21/gen-pubcert.sh wireless-regdb-2020.04.29/gen-pubcert.sh
3,4c3,4
< if [[ $# -ne 3 ]]; then
< 	echo "Usage: $0 priv-key out-file common-name"
---
> if [[ $# -ne 2 ]]; then
> 	echo "Usage: $0 priv-key out-file"
16c16
< 		commonName = $3
---
> 		commonName = sforshee
diff --color -r wireless-regdb-2021.04.21/Makefile wireless-regdb-2020.04.29/Makefile
83c83
< 	./gen-pubcert.sh $(REGDB_PRIVKEY) $(REGDB_PUBCERT) $(REGDB_AUTHOR)
---
> 	./gen-pubcert.sh $(REGDB_PRIVKEY) $(REGDB_PUBCERT)
Binary files wireless-regdb-2021.04.21/regulatory.bin and wireless-regdb-2020.04.29/regulatory.bin differ
Binary files wireless-regdb-2021.04.21/regulatory.db and wireless-regdb-2020.04.29/regulatory.db differ
Binary files wireless-regdb-2021.04.21/regulatory.db.p7s and wireless-regdb-2020.04.29/regulatory.db.p7s differ
diff --color -r wireless-regdb-2021.04.21/sha1sum.txt wireless-regdb-2020.04.29/sha1sum.txt
1c1
< eefdcdb489db066cd4807a72199d468f4132fff8  db.txt
---
> 6fb563dd8cd662d23c1f2551a035de08e1e45ec5  db.txt
```
