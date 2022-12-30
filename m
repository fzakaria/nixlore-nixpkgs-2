From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.zarr: Illegal instruction
Date: Fri, 30 Dec 2022 18:01:35 +0000
Message-ID: <157674.c1368034387@nixpkgs.nixlore.dev>
In-Reply-To: <157674@nixpkgs.nixlore.dev>
References: <157674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157674#issuecomment-1368034387
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into this as well. Using an Intel Xeon `E5-2687W`.  with flags:
```
 flags           : fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc arpr pdcm pcid dca sse4_1 sse4_2 x2apic popcnt tsc_deadline_timer aes xsave avx lahf_lm epb pti tpr_shadow vnmi flexpriority ept vpid xsaveopt dtherm ida arat pln pts
```

I don't know how to better determine what illegal instruction was executed.

I'm not sure `zarr` is the responsible package. I'm leaning towards `numpy`. That said, python packaging is not something I'm familiar with so ???
