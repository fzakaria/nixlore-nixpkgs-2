From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 20 Nov 2023 12:06:02 +0000
Message-ID: <248972.c1818941797@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1818941797
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply.
```
coretemp-isa-0000
Adapter: ISA adapter
Package id 0:  +60.0°C  (high = +100.0°C, crit = +100.0°C)
Core 0:        +59.0°C  (high = +100.0°C, crit = +100.0°C)
Core 4:        +60.0°C  (high = +100.0°C, crit = +100.0°C)
Core 8:        +56.0°C  (high = +100.0°C, crit = +100.0°C)
Core 12:       +58.0°C  (high = +100.0°C, crit = +100.0°C)
Core 16:       +58.0°C  (high = +100.0°C, crit = +100.0°C)
Core 17:       +58.0°C  (high = +100.0°C, crit = +100.0°C)
Core 18:       +58.0°C  (high = +100.0°C, crit = +100.0°C)
Core 19:       +58.0°C  (high = +100.0°C, crit = +100.0°C)
Core 20:       +55.0°C  (high = +100.0°C, crit = +100.0°C)
Core 21:       +55.0°C  (high = +100.0°C, crit = +100.0°C)
Core 22:       +55.0°C  (high = +100.0°C, crit = +100.0°C)
Core 23:       +57.0°C  (high = +100.0°C, crit = +100.0°C)

BAT1-acpi-0
Adapter: ACPI interface
in0:          16.57 V
curr1:         5.00 mA

nvme-pci-0100
Adapter: PCI adapter
Composite:    +43.9°C  (low  =  -5.2°C, high = +89.8°C)
                       (crit = +93.8°C)

iwlwifi_1-virtual-0
Adapter: Virtual device
temp1:        +49.0°C

acpitz-acpi-0
Adapter: ACPI interface
temp1:        +62.8°C  (crit = +210.0°C)
temp2:        +55.8°C  (crit = +210.0°C)
temp3:        +58.8°C  (crit = +210.0°C)
temp4:        +54.8°C  (crit = +210.0°C)
temp5:        +34.8°C  (crit = +210.0°C)
```

BTW: Those last lines make me a bit nervous: ``crit = +210.0°C``.
Should I change anything?
