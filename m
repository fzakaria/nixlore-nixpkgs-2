From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Sun, 13 Aug 2023 08:02:32 +0000
Message-ID: <248592.c1676272680@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1676272680
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
```
...
checking for C compiler default output file name... a.out                                                                                                                                                                                      
...skipping...                                                                                                                                                                                                                                 
                                                                                                                                                                                                                                               
.. contents:: :depth: 2                                                                                                                                                                                                                        
                                                                                                                                                                                                                                               
FAIL: rngtestjitter.sh                                                                                                                                                                                                                         
======================                                                                                                                                                                                                                         
                                                                                                                                                                                                                                               
Disabling 0: Hardware RNG Device (hwrng)                                                                                                                                                                                                       
Disabling 2: Intel RDRAND Instruction RNG (rdrand)                                                                                                                                                                                             
Disabling 1: TPM RNG Device (tpm)                                                                                                                                                                                                              
Initializing available sources                                                                                                                                                                                                                 
[jitter]: JITTER timeout set to 10 sec                                                                                                                                                                                                         
[jitter]: Initializing AES buffer                                                                                                                                                                                                              
[jitter]: Enabling JITTER rng support                                                                                                                                                                                                          
[jitter]: Initialized                                                                                                                                                                                                                          
[pkcs11]: No pkcs11 slots available                                                                                                                                                                                                            
[pkcs11]: Initialization Failed                                                                                                                                                                                                                
[rtlsdr]: Initialization Failed                                                                                                                                                                                                                
unable to adjust write_wakeup_threshold: Permission denied                                                                                                                                                                                     
rngtest: bits received from input: 2000064                                                                                                                                                                                                     
rngtest: bits sent to output: 1980000                                                                                                                                                                                                          
rngtest: FIPS 140-2 successes: 99                                                                                                                                                                                                              
rngtest: FIPS 140-2 failures: 1                                                                                                                                                                                                                
rngtest: FIPS 140-2(2001-10-10) Monobit: 0                                                                                                                                                                                                     
rngtest: FIPS 140-2(2001-10-10) Poker: 0                                                                                                                                                                                                       
rngtest: FIPS 140-2(2001-10-10) Runs: 1                                                                                                                                                                                                        
rngtest: FIPS 140-2(2001-10-10) Long run: 0                                                                                                                                                                                                    
rngtest: FIPS 140-2(2001-10-10) Continuous run: 0                                                                                                                                                                                              
rngtest: input channel speed: (min=4.500; avg=23.000; max=19073.486)Mibits/s                                                                                                                                                                   
rngtest: FIPS tests speed: (min=41.736; avg=131.179; max=149.012)Mibits/s                                                                                                                                                                      
rngtest: output channel speed: (min=2.661; avg=9.757; max=18.626)Gibits/s                                                                                                                                                                      
rngtest: Program run time: 6905012 microseconds                                                                                                                                                                                                
killing                                                                                                                                                                                                                                        
FAIL rngtestjitter.sh (exit status: 1)                                                                                                                                                                                                         
                                                                                                                                                                                                                                               
============================================================================                                                                                                                                                                   
Testsuite summary for rng-tools 6.16                                                                                                                                                                                                           
============================================================================                                                                                                                                                                   
# TOTAL: 3                                                                                                                                                                                                                                     
# PASS:  2                                                                                                                                                                                                                                     
# SKIP:  0                                                                                                                                                                                                                                     
# XFAIL: 0                                                                                                                                                                                                                                     
# FAIL:  1                                                                                                                                                                                                                                     
# XPASS: 0                                                                                                                                                                                                                                     
# ERROR: 0                                                                                                                                                                                                                                     
============================================================================                                                                                                                                                                   
See tests/test-suite.log                                                                                                                                                                                                                       
Please report to Neil Horman <nhorman@tuxdriver.com>                                                                                                                                                                                           
============================================================================ 
```
